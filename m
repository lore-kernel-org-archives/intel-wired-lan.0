Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABBF606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 24 Dec 2026 05:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=S389PsRn;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TpdfVwLr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3CD5440C82;
	Thu, 24 Dec 2026 05:06:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DSllZ_JCVENZ; Thu, 24 Dec 2026 05:06:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 92A0940C84
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798088764;
	b=Ed05FugFssQV88ZR7sG4G1w8vbMPXbihIU4ZUiZx7XfR61M+5OoFDTHAX2AyBiM2EjDQ
	 P4W59gq7fkeiz+Iimjt1Hgqq5q24Z6oCVpbFSBKulsqsVguP1+wkplJ6Ws/QVkJ6e+BVL
	 R9kEaD6HpTemyW5fZqiLvWmrrv19brC/Ur7EkHy+KXltqA2uiPzGMrEDtZGIhA5P9hJTX
	 C7Zu8uI43WE1B8mTsNAiG8b6sFuSS4SyD9wSEtRyf7ldr08B5irWej3zchiWFmDAaJRWF
	 BgbJoVXJhuwZSDrIGtPmMWDNsZNjzRuALE93AbGBI2ztW5VtlUmfDzbW9vKh7sG2B2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798088764;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=E6Q7K4ishSbxiCcXuW1px7G/VUBlMkWM0UDiP78Y9PA=;
	b=eYWqXL1mNdFqdZLMKF5/whQwgzGVGPVRDzo9WMt/yJdKKw/vQMjqW9ydFHFyp6ApYonK
	 ItX8OHF5LxR08IGRrhlXlIq5NUsHPEx00rDVJqxWGa9I++NiEWMEa+XsDLz9zRgyGO54W
	 sNgzmWoBus19DR7wPrDx7qUxf/DQ039BsfW3frpMF/SNBGs48PHGp9ODI9tHuv3LtFwUX
	 T+zcQCNoYYPH4D/ld9dQp30QOnmseKTFbOw/sJACdgRKYD3VYa3qsDAC/8u5jVTkk2nW1
	 UJ1n61VMciCDaJs7AvPfEgAqx3d5Ehuh+MjLQ/eaPM1vQ9qtDyBxnP6FWQc5BJBjwYg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TpdfVwLr;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798088764;
	bh=E6Q7K4ishSbxiCcXuW1px7G/VUBlMkWM0UDiP78Y9PA=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=S389PsRnQxh/llvEVrDJ8Vpt+s90glF9fxpKcJ8TL4JymGYeQG+1Wsx8KfLNeXbwg
	 6L1wGQLnDbGpdlUY1BB9ZQjLglN/CJVngLpNs9fDa7PgK1v/U6Z+M2E+BiBMek0Tkd
	 NbAdrsKaFL/oUUQBMxZHkNc0edxacDvJhqo+8YElFXEIE28AvAXnsyN3srstXlFoiQ
	 AJZnO8QrGGJ9ppivgMUWGcfcu/9izEtQ0dswXn3/d0e6xmOecf51OZuU2WKF56Pe1x
	 GdMQLte+U2km/U6qK591TscRenShmeTG3x1t6p8t/FG1WCM6v+Hk6JL01dp46D4SWH
	 /6YxUPAUpwVHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 92A0940C84;
	Thu, 24 Dec 2026 05:06:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6C4722F5
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 05:06:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5D6F040C84
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 05:06:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U8QNdj-ocR0t for <intel-wired-lan@lists.osuosl.org>;
 Thu, 24 Dec 2026 05:06:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 53BB140C82
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=198.175.65.14
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.14;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=TpdfVwLr
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 53BB140C82
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 05:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798088760; x=1829624760; h=date:from:to:subject:message-id;
 bh=E6Q7K4ishSbxiCcXuW1px7G/VUBlMkWM0UDiP78Y9PA=;
 b=TpdfVwLrrcb6azAu9MaV7Owy0+CJeNp4q/ftCGTGsww55MSmaFKV+8im
 sQ7+T7OQx5a1XgKklDLaUVpDt4SD379mDezXxKPcyoOi4Zb/HBsDPGQVu
 KoACByLfmrzNbBXvcFuGoDstNYEekFv/U8CmFInlto76X56el843MPZ3w
 wAiNIIsD2KVgDirdY8SOPN6LHJWw/ssHeuD21XPkprJ7uImFKO1R5GL6N
 fOt5ykpbBxZKf511epCkWHjOj7WdLnjLxwsTRWt4s7vsVcK2+X/Cfh7q0
 u12gUqsW7uZcuCTOUjzAiIpy9VuIsgXjamIKiNDqn4xNHyShsqTDjYExK Q==;
X-CSE-ConnectionGUID: h60UypWUTZmqMb6pYXW4tg==
X-CSE-MsgGUID: GKFMpjJdR4+iR6zaRITXEA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7140130"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7140130"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 21:05:59 -0800
X-CSE-ConnectionGUID: B+k24+4aQ1SGUQWhPROJDQ==
X-CSE-MsgGUID: vBhYFC+RTEqqJ0WHT+fz6g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="19354406"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
 by orviesa008.jf.intel.com with ESMTP; 23 Dec 2026 21:05:58 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xgb1X-000000007ed-3r6b;
 Thu, 24 Dec 2026 05:05:55 +0000
Date: Thu, 24 Dec 2026 13:05:06 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-next-queue:dev-queue] BUILD SUCCESS
 2d73360eb25127100aa6067cec588800b6b83b67
Message-ID: <20261224130506.iAKgdAiR-lkp@intel.com>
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

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git dev-queue
branch HEAD: 2d73360eb25127100aa6067cec588800b6b83b67  igb: report the EEE LPI counters in the ethtool statistics

elapsed time: 2092m

configs tested: 452
configs skipped: 11

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                       defconfig    clang-22
alpha        randconfig-2000-20261223    gcc-9.5.0
alpha        randconfig-2000-20261224    gcc-10.5.0
alpha        randconfig-2001-20261223    gcc-9.5.0
alpha        randconfig-2001-20261224    gcc-10.5.0
alpha        randconfig-2200-20261223    gcc-9.5.0  smatch
alpha        randconfig-2200-20261224    gcc-10.5.0 smatch
alpha       randconfig-r2100-20261223    gcc-12.5.0 cocci
alpha       randconfig-r2108-20261224    gcc-8.5.0  cocci
alpha       randconfig-r2300-20261223    gcc-16.2.0 sparse
alpha       randconfig-r2302-20261223    gcc-16.2.0 sparse
arc                      alldefconfig    gcc-16.2.0
arc                      allmodconfig    clang-24
arc                       allnoconfig    gcc-16.2.0
arc                  axs101_defconfig    gcc-16.2.0
arc                         defconfig    clang-22
arc          randconfig-2000-20261223    gcc-13.5.0
arc          randconfig-2001-20261223    gcc-13.5.0
arc          randconfig-2002-20261223    gcc-13.5.0
arc          randconfig-2003-20261223    gcc-13.5.0
arc          randconfig-2004-20261223    gcc-13.5.0
arc          randconfig-2005-20261223    gcc-13.5.0
arc          randconfig-2006-20261223    gcc-10.5.0
arc          randconfig-2006-20261224    clang-17
arc          randconfig-2007-20261223    gcc-10.5.0
arc          randconfig-2007-20261224    clang-17
arc          randconfig-2200-20261223    gcc-13.5.0 smatch
arc          randconfig-2200-20261224    gcc-14.4.0 smatch
arc         randconfig-r2111-20261224    gcc-8.5.0  cocci
arc         randconfig-r2301-20261223    clang-24   sparse
arc         randconfig-r2304-20261223    clang-24   sparse
arc         randconfig-r2304-20261223    gcc-12.5.0 sparse
arm                       allnoconfig    gcc-16.2.0
arm                      allyesconfig    clang-24
arm                         defconfig    clang-22
arm                  gemini_defconfig    clang-24
arm                multi_v7_defconfig    gcc-16.2.0
arm               netwinder_defconfig    gcc-16.2.0
arm          randconfig-2000-20261223    clang-23
arm          randconfig-2000-20261224    gcc-8.5.0
arm          randconfig-2001-20261223    clang-23
arm          randconfig-2001-20261224    gcc-8.5.0
arm          randconfig-2002-20261223    clang-23
arm          randconfig-2002-20261224    gcc-8.5.0
arm          randconfig-2003-20261223    gcc-10.5.0
arm          randconfig-2003-20261224    clang-17
arm          randconfig-2004-20261223    gcc-10.5.0
arm          randconfig-2004-20261224    clang-17
arm          randconfig-2005-20261223    gcc-10.5.0
arm          randconfig-2005-20261224    clang-17
arm          randconfig-2006-20261223    gcc-10.5.0
arm          randconfig-2006-20261224    clang-17
arm          randconfig-2200-20261223    clang-24   smatch
arm          randconfig-2200-20261224    clang-17   smatch
arm         randconfig-r2101-20261223    clang-24   cocci
arm         randconfig-r2308-20261223    clang-20   sparse
arm         randconfig-r2309-20261223    clang-20   sparse
arm                spear3xx_defconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    clang-22
arm64        randconfig-2000-20261223    clang-23
arm64        randconfig-2000-20261224    gcc-8.5.0
arm64        randconfig-2001-20261223    clang-23
arm64        randconfig-2001-20261224    gcc-8.5.0
arm64        randconfig-2002-20261223    clang-23
arm64        randconfig-2002-20261224    gcc-8.5.0
arm64        randconfig-2003-20261223    gcc-13.5.0
arm64        randconfig-2003-20261224    gcc-14.4.0
arm64        randconfig-2004-20261223    gcc-13.5.0
arm64        randconfig-2004-20261224    gcc-14.4.0
arm64        randconfig-2005-20261223    gcc-13.5.0
arm64        randconfig-2005-20261224    gcc-14.4.0
arm64        randconfig-2006-20261223    gcc-13.5.0
arm64        randconfig-2006-20261224    gcc-14.4.0
arm64        randconfig-2200-20261223    gcc-10.5.0 smatch
arm64        randconfig-2200-20261224    gcc-8.5.0  smatch
arm64       randconfig-r2109-20261224    clang-24   cocci
arm64       randconfig-r2305-20261223    clang-24   sparse
arm64       randconfig-r2311-20261223    clang-20   sparse
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    clang-22
csky         randconfig-2000-20261223    gcc-11.5.0
csky         randconfig-2000-20261224    gcc-12.5.0
csky         randconfig-2001-20261223    gcc-11.5.0
csky         randconfig-2001-20261224    gcc-12.5.0
csky         randconfig-2002-20261223    gcc-13.5.0
csky         randconfig-2002-20261224    gcc-14.4.0
csky         randconfig-2003-20261223    gcc-13.5.0
csky         randconfig-2003-20261224    gcc-14.4.0
csky         randconfig-2200-20261223    gcc-13.5.0 smatch
csky         randconfig-2200-20261224    gcc-14.4.0 smatch
csky        randconfig-r2101-20261223    gcc-16.2.0 cocci
csky        randconfig-r2110-20261224    gcc-8.5.0  cocci
csky        randconfig-r2300-20261223    gcc-16.2.0 sparse
csky        randconfig-r2302-20261223    clang-24   sparse
csky        randconfig-r2302-20261223    gcc-12.5.0 sparse
csky        randconfig-r2311-20261223    clang-24   sparse
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261223    gcc-11.5.0
hexagon      randconfig-2000-20261224    gcc-12.5.0
hexagon      randconfig-2001-20261223    gcc-11.5.0
hexagon      randconfig-2001-20261224    gcc-12.5.0
hexagon      randconfig-2002-20261223    gcc-9.5.0
hexagon      randconfig-2002-20261224    gcc-11.5.0
hexagon      randconfig-2003-20261223    gcc-9.5.0
hexagon      randconfig-2003-20261224    gcc-11.5.0
hexagon      randconfig-2200-20261223    clang-17   smatch
hexagon      randconfig-2200-20261224    clang-24   smatch
hexagon     randconfig-r2105-20261223    gcc-12.5.0 cocci
hexagon     randconfig-r2304-20261223    gcc-16.2.0 sparse
hexagon     randconfig-r2305-20261223    gcc-12.5.0 sparse
hexagon     randconfig-r2307-20261223    clang-24   sparse
i386                      allnoconfig    gcc-16.2.0
i386                        defconfig    clang-22
i386         randconfig-2000-20261223    gcc-14
i386         randconfig-2001-20261223    gcc-14
i386         randconfig-2002-20261223    gcc-14
i386         randconfig-2003-20261223    gcc-14
i386         randconfig-2004-20261223    gcc-14
i386         randconfig-2005-20261223    gcc-14
i386         randconfig-2006-20261223    clang-23
i386         randconfig-2007-20261223    clang-23
i386         randconfig-2008-20261223    clang-23
i386         randconfig-2009-20261223    clang-23
i386         randconfig-2010-20261223    clang-23
i386         randconfig-2011-20261223    clang-23
i386         randconfig-2012-20261223    clang-23
i386         randconfig-2100-20261223    clang-23   cocci
i386         randconfig-2101-20261223    clang-23   cocci
i386         randconfig-2102-20261223    clang-23   cocci
i386         randconfig-2103-20261223    clang-23   cocci
i386         randconfig-2104-20261223    clang-23   cocci
i386         randconfig-2105-20261223    clang-23   cocci
i386         randconfig-2200-20261223    gcc-14     smatch
i386         randconfig-2200-20261224    gcc-14     smatch
i386         randconfig-2300-20261223    gcc-14     sparse
i386         randconfig-2301-20261223    gcc-14     sparse
i386         randconfig-2302-20261223    gcc-14     sparse
i386        randconfig-r2103-20261223    gcc-16.2.0 cocci
i386        randconfig-r2105-20261223    clang-24   cocci
i386        randconfig-r2106-20261223    gcc-12.5.0 cocci
i386        randconfig-r2106-20261224    clang-24   cocci
i386        randconfig-r2108-20261223    gcc-12.5.0 cocci
i386        randconfig-r2110-20261223    gcc-8.5.0  cocci
i386        randconfig-r2111-20261223    gcc-12.5.0 cocci
i386        randconfig-r2301-20261223    gcc-16.2.0 sparse
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    gcc-16.2.0
loongarch    randconfig-2000-20261223    gcc-11.5.0
loongarch    randconfig-2001-20261223    gcc-11.5.0
loongarch    randconfig-2002-20261223    gcc-9.5.0
loongarch    randconfig-2002-20261224    gcc-11.5.0
loongarch    randconfig-2003-20261223    gcc-9.5.0
loongarch    randconfig-2003-20261224    gcc-11.5.0
loongarch    randconfig-2200-20261223    clang-24   smatch
loongarch    randconfig-2200-20261224    clang-24   smatch
loongarch   randconfig-r2106-20261223    gcc-12.5.0 cocci
loongarch   randconfig-r2109-20261223    gcc-8.5.0  cocci
loongarch   randconfig-r2110-20261224    clang-24   cocci
loongarch   randconfig-r2301-20261223    gcc-12.5.0 sparse
loongarch   randconfig-r2304-20261223    gcc-16.2.0 sparse
loongarch   randconfig-r2307-20261223    gcc-8.5.0  sparse
loongarch   randconfig-r2308-20261223    clang-24   sparse
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    clang-24
m68k                        defconfig    gcc-16.2.0
m68k                m5307c3_defconfig    clang-24
m68k               m5329evb_defconfig    clang-24
m68k                m5407c3_defconfig    gcc-16.2.0
m68k                  multi_defconfig    gcc-16.2.0
m68k                mvme147_defconfig    gcc-16.2.0
m68k                    q40_defconfig    clang-24
m68k                    q40_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261223    gcc-9.5.0
m68k         randconfig-2000-20261224    gcc-10.5.0
m68k         randconfig-2001-20261223    gcc-9.5.0
m68k         randconfig-2001-20261224    gcc-10.5.0
m68k         randconfig-2200-20261223    gcc-16.2.0 smatch
m68k         randconfig-2200-20261224    gcc-15.3.0 smatch
m68k        randconfig-r2109-20261223    gcc-12.5.0 cocci
m68k        randconfig-r2111-20261224    clang-24   cocci
m68k                  sun3x_defconfig    gcc-16.2.0
microblaze                allnoconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261223    gcc-9.5.0
microblaze   randconfig-2000-20261224    gcc-10.5.0
microblaze   randconfig-2001-20261223    gcc-9.5.0
microblaze   randconfig-2001-20261224    gcc-10.5.0
microblaze   randconfig-2200-20261223    gcc-8.5.0  smatch
microblaze   randconfig-2200-20261224    gcc-14.4.0 smatch
microblaze  randconfig-r2100-20261223    gcc-16.2.0 cocci
mips                     allmodconfig    gcc-16.2.0
mips                      allnoconfig    gcc-16.2.0
mips              bmips_stb_defconfig    gcc-16.2.0
mips                 cobalt_defconfig    gcc-16.2.0
mips          decstation_64_defconfig    gcc-16.2.0
mips             eyeq6lplus_defconfig    gcc-16.2.0
mips                   ip27_defconfig    clang-24
mips              malta_kvm_defconfig    gcc-16.2.0
mips                maltaup_defconfig    gcc-16.2.0
mips              pic32mzda_defconfig    gcc-16.2.0
mips         randconfig-2000-20261223    gcc-15.3.0
mips         randconfig-2001-20261223    gcc-15.3.0
mips         randconfig-2002-20261223    gcc-15.3.0
mips         randconfig-2200-20261223    clang-24   smatch
mips         randconfig-2200-20261224    gcc-12.5.0 smatch
mips        randconfig-r2103-20261223    gcc-12.5.0 cocci
mips        randconfig-r2104-20261223    clang-24   cocci
mips        randconfig-r2301-20261223    gcc-16.2.0 sparse
mips        randconfig-r2310-20261223    clang-20   sparse
mips                   xway_defconfig    gcc-16.2.0
nios2                    allmodconfig    gcc-16.2.0
nios2                       defconfig    gcc-16.2.0
nios2        randconfig-2000-20261223    gcc-11.5.0
nios2        randconfig-2001-20261223    gcc-11.5.0
nios2        randconfig-2002-20261223    gcc-9.5.0
nios2        randconfig-2002-20261224    gcc-11.5.0
nios2        randconfig-2003-20261223    gcc-9.5.0
nios2        randconfig-2003-20261224    gcc-11.5.0
nios2        randconfig-2200-20261223    gcc-9.5.0  smatch
nios2        randconfig-2200-20261224    gcc-10.5.0 smatch
nios2       randconfig-r2101-20261223    gcc-12.5.0 cocci
nios2       randconfig-r2109-20261223    gcc-12.5.0 cocci
nios2       randconfig-r2308-20261223    gcc-8.5.0  sparse
openrisc                 allmodconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc            or1ksim_defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261223    gcc-15.3.0
openrisc     randconfig-2001-20261223    gcc-15.3.0
openrisc     randconfig-2002-20261223    gcc-15.3.0
openrisc     randconfig-2200-20261223    gcc-16.2.0 smatch
openrisc     randconfig-2200-20261224    gcc-14.4.0 smatch
openrisc    randconfig-r2107-20261223    gcc-8.5.0  cocci
openrisc    randconfig-r2109-20261224    gcc-8.5.0  cocci
openrisc    randconfig-r2302-20261223    gcc-16.2.0 sparse
openrisc    randconfig-r2308-20261223    clang-24   sparse
openrisc    randconfig-r2309-20261223    clang-24   sparse
parisc                   allmodconfig    gcc-16.2.0
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261223    gcc-11.5.0
parisc       randconfig-2001-20261223    gcc-11.5.0
parisc       randconfig-2002-20261223    clang-17
parisc       randconfig-2002-20261224    clang-24
parisc       randconfig-2003-20261223    clang-17
parisc       randconfig-2003-20261224    clang-24
parisc       randconfig-2200-20261223    gcc-11.5.0 smatch
parisc       randconfig-2200-20261224    gcc-12.5.0 smatch
parisc      randconfig-r2106-20261223    gcc-8.5.0  cocci
parisc      randconfig-r2108-20261224    clang-24   cocci
parisc      randconfig-r2305-20261223    gcc-16.2.0 sparse
parisc      randconfig-r2309-20261223    clang-24   sparse
parisc      randconfig-r2310-20261223    clang-24   sparse
parisc64                    defconfig    gcc-16.2.0
powerpc                  allmodconfig    gcc-16.2.0
powerpc              arches_defconfig    gcc-16.2.0
powerpc           bluestone_defconfig    gcc-16.2.0
powerpc                  g5_defconfig    clang-24
powerpc                icon_defconfig    gcc-16.2.0
powerpc             ksi8560_defconfig    clang-24
powerpc              pcm030_defconfig    clang-24
powerpc             powernv_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261223    gcc-8.5.0
powerpc      randconfig-2001-20261223    gcc-8.5.0
powerpc      randconfig-2002-20261223    gcc-8.5.0
powerpc      randconfig-2003-20261223    clang-17
powerpc      randconfig-2003-20261224    clang-24
powerpc      randconfig-2004-20261223    clang-17
powerpc      randconfig-2004-20261224    clang-24
powerpc      randconfig-2200-20261223    gcc-8.5.0  smatch
powerpc      randconfig-2200-20261224    gcc-15.3.0 smatch
powerpc     randconfig-r2100-20261223    clang-24   cocci
powerpc     randconfig-r2104-20261223    gcc-16.2.0 cocci
powerpc     randconfig-r2108-20261223    gcc-12.5.0 cocci
powerpc     randconfig-r2111-20261223    gcc-12.5.0 cocci
powerpc     randconfig-r2306-20261223    clang-24   sparse
powerpc     randconfig-r2311-20261223    gcc-8.5.0  sparse
powerpc             sequoia_defconfig    gcc-16.2.0
powerpc         xes_mpc85xx_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261223    gcc-8.5.0
powerpc64    randconfig-2001-20261223    gcc-8.5.0
powerpc64    randconfig-2002-20261223    gcc-8.5.0
powerpc64    randconfig-2003-20261223    clang-17
powerpc64    randconfig-2003-20261224    clang-24
powerpc64    randconfig-2004-20261223    clang-17
powerpc64    randconfig-2004-20261224    clang-24
powerpc64    randconfig-2200-20261224    clang-24   smatch
powerpc64   randconfig-r2100-20261223    gcc-12.5.0 cocci
powerpc64   randconfig-r2101-20261223    gcc-12.5.0 cocci
powerpc64   randconfig-r2107-20261224    gcc-8.5.0  cocci
powerpc64   randconfig-r2111-20261223    gcc-8.5.0  cocci
powerpc64   randconfig-r2307-20261223    clang-24   sparse
riscv                    allyesconfig    clang-24
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261223    gcc-8.5.0
riscv        randconfig-2001-20261223    gcc-8.5.0
riscv        randconfig-2002-20261223    gcc-8.5.0
riscv        randconfig-2003-20261223    gcc-8.5.0
riscv        randconfig-2004-20261223    gcc-8.5.0
riscv        randconfig-2005-20261223    gcc-8.5.0
riscv        randconfig-2006-20261223    gcc-13.5.0
riscv        randconfig-2007-20261223    gcc-13.5.0
riscv        randconfig-2200-20261223    clang-24   smatch
riscv        randconfig-2200-20261224    gcc-8.5.0  smatch
riscv       randconfig-r2107-20261223    gcc-12.5.0 cocci
riscv       randconfig-r2310-20261223    gcc-8.5.0  sparse
s390                     allyesconfig    gcc-16.2.0
s390                  debug_defconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261223    clang-24
s390         randconfig-2000-20261224    gcc-8.5.0
s390         randconfig-2001-20261223    clang-24
s390         randconfig-2001-20261224    gcc-8.5.0
s390         randconfig-2002-20261223    clang-24
s390         randconfig-2002-20261224    gcc-8.5.0
s390         randconfig-2003-20261223    clang-24
s390         randconfig-2003-20261224    gcc-8.5.0
s390         randconfig-2004-20261223    clang-24
s390         randconfig-2004-20261224    gcc-8.5.0
s390         randconfig-2005-20261223    clang-24
s390         randconfig-2005-20261224    gcc-8.5.0
s390         randconfig-2006-20261223    gcc-13.5.0
s390         randconfig-2007-20261223    gcc-13.5.0
s390         randconfig-2200-20261223    clang-23   smatch
s390         randconfig-2200-20261224    gcc-11.5.0 smatch
s390        randconfig-r2107-20261223    gcc-12.5.0 cocci
s390        randconfig-r2309-20261223    gcc-8.5.0  sparse
sh                          defconfig    clang-24
sh           randconfig-2000-20261223    gcc-13.5.0
sh           randconfig-2000-20261224    gcc-10.5.0
sh           randconfig-2001-20261223    gcc-13.5.0
sh           randconfig-2001-20261224    gcc-10.5.0
sh           randconfig-2002-20261223    gcc-13.5.0
sh           randconfig-2002-20261224    gcc-10.5.0
sh           randconfig-2003-20261223    gcc-13.5.0
sh           randconfig-2003-20261224    gcc-10.5.0
sh           randconfig-2004-20261223    gcc-13.5.0
sh           randconfig-2004-20261224    gcc-10.5.0
sh           randconfig-2005-20261223    gcc-13.5.0
sh           randconfig-2005-20261224    gcc-10.5.0
sh           randconfig-2006-20261223    gcc-13.5.0
sh           randconfig-2007-20261223    gcc-13.5.0
sh           randconfig-2200-20261223    gcc-16.2.0 smatch
sh          randconfig-r2105-20261223    gcc-16.2.0 cocci
sh          randconfig-r2110-20261223    gcc-12.5.0 cocci
sh          randconfig-r2300-20261223    clang-24   sparse
sh          randconfig-r2300-20261223    gcc-12.5.0 sparse
sh          randconfig-r2303-20261223    gcc-16.2.0 sparse
sh          randconfig-r2306-20261223    clang-20   sparse
sh          randconfig-r2311-20261223    clang-24   sparse
sh                  sdk7780_defconfig    gcc-16.2.0
sh                   se7619_defconfig    gcc-16.2.0
sh                   se7721_defconfig    gcc-16.2.0
sh                  urquell_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261223    clang-17
sparc        randconfig-2000-20261224    clang-19
sparc        randconfig-2001-20261223    clang-17
sparc        randconfig-2001-20261224    clang-19
sparc        randconfig-2002-20261223    gcc-15.3.0
sparc        randconfig-2002-20261224    gcc-16.2.0
sparc        randconfig-2003-20261223    gcc-15.3.0
sparc        randconfig-2003-20261224    gcc-16.2.0
sparc        randconfig-2200-20261223    gcc-16.2.0 smatch
sparc        randconfig-2200-20261224    gcc-8.5.0  smatch
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261223    clang-17
sparc64      randconfig-2000-20261224    clang-19
sparc64      randconfig-2001-20261223    clang-17
sparc64      randconfig-2001-20261224    clang-19
sparc64      randconfig-2002-20261223    gcc-15.3.0
sparc64      randconfig-2002-20261224    gcc-16.2.0
sparc64      randconfig-2003-20261223    gcc-15.3.0
sparc64      randconfig-2003-20261224    gcc-16.2.0
sparc64      randconfig-2200-20261223    clang-24   smatch
sparc64      randconfig-2200-20261224    gcc-8.5.0  smatch
sparc64     randconfig-r2105-20261223    gcc-12.5.0 cocci
sparc64     randconfig-r2306-20261223    gcc-8.5.0  sparse
sparc64     randconfig-r2307-20261223    clang-20   sparse
um                          defconfig    clang-24
um                     i386_defconfig    clang-24
um           randconfig-2000-20261223    clang-17
um           randconfig-2000-20261224    clang-19
um           randconfig-2001-20261223    clang-17
um           randconfig-2001-20261224    clang-19
um           randconfig-2002-20261223    gcc-15.3.0
um           randconfig-2002-20261224    gcc-16.2.0
um           randconfig-2003-20261223    gcc-15.3.0
um           randconfig-2003-20261224    gcc-16.2.0
um           randconfig-2200-20261223    clang-24   smatch
um           randconfig-2200-20261224    clang-23   smatch
um          randconfig-r2103-20261223    clang-24   cocci
um          randconfig-r2107-20261224    clang-24   cocci
um          randconfig-r2303-20261223    clang-24   sparse
um          randconfig-r2310-20261223    clang-24   sparse
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    clang-24
x86_64                          kexec    gcc-14
x86_64       randconfig-2000-20261223    clang-23
x86_64       randconfig-2001-20261223    clang-23
x86_64       randconfig-2002-20261223    clang-23
x86_64       randconfig-2003-20261223    clang-23
x86_64       randconfig-2004-20261223    clang-23
x86_64       randconfig-2005-20261223    clang-23
x86_64       randconfig-2006-20261223    gcc-14
x86_64       randconfig-2007-20261223    gcc-14
x86_64       randconfig-2008-20261223    gcc-14
x86_64       randconfig-2009-20261223    gcc-14
x86_64       randconfig-2010-20261223    gcc-14
x86_64       randconfig-2011-20261223    gcc-14
x86_64       randconfig-2100-20261223    gcc-14     cocci
x86_64       randconfig-2101-20261223    gcc-14     cocci
x86_64       randconfig-2102-20261223    gcc-14     cocci
x86_64       randconfig-2103-20261223    gcc-14     cocci
x86_64       randconfig-2104-20261223    gcc-14     cocci
x86_64       randconfig-2105-20261223    gcc-14     cocci
x86_64       randconfig-2200-20261223    gcc-14     smatch
x86_64       randconfig-2200-20261224    gcc-12     smatch
x86_64       randconfig-2300-20261223    gcc-14     sparse
x86_64       randconfig-2301-20261223    gcc-14     sparse
x86_64       randconfig-2302-20261223    gcc-14     sparse
x86_64      randconfig-r2102-20261223    clang-24   cocci
x86_64      randconfig-r2102-20261223    gcc-12.5.0 cocci
x86_64      randconfig-r2102-20261223    gcc-16.2.0 cocci
x86_64      randconfig-r2108-20261223    gcc-8.5.0  cocci
x86_64      randconfig-r2306-20261223    clang-24   sparse
x86_64                       rhel-9.9    gcc-14
x86_64                   rhel-9.9-bpf    clang-23
x86_64                  rhel-9.9-func    gcc-14
x86_64            rhel-9.9-kselftests    gcc-14
x86_64                 rhel-9.9-kunit    clang-23
x86_64                   rhel-9.9-ltp    clang-23
x86_64                  rhel-9.9-rust    clang-23
xtensa                   allyesconfig    gcc-16.2.0
xtensa          cadence_csp_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261223    gcc-11.5.0
xtensa       randconfig-2000-20261224    gcc-12.5.0
xtensa       randconfig-2001-20261223    gcc-11.5.0
xtensa       randconfig-2001-20261224    gcc-12.5.0
xtensa       randconfig-2002-20261223    gcc-15.3.0
xtensa       randconfig-2002-20261224    gcc-16.2.0
xtensa       randconfig-2003-20261223    gcc-15.3.0
xtensa       randconfig-2003-20261224    gcc-16.2.0
xtensa       randconfig-2200-20261223    gcc-15.3.0 smatch
xtensa       randconfig-2200-20261224    gcc-16.2.0 smatch
xtensa      randconfig-r2104-20261223    gcc-12.5.0 cocci
xtensa      randconfig-r2106-20261224    gcc-8.5.0  cocci
xtensa      randconfig-r2303-20261223    gcc-12.5.0 sparse
xtensa      randconfig-r2303-20261223    gcc-16.2.0 sparse
xtensa      randconfig-r2305-20261223    gcc-16.2.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
